From: "keysmashes" <keysmashes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: firefox wrapper: ability to customise autoconfig.js
Date: Wed, 27 Mar 2024 21:55:06 +0000
Message-ID: <299595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/299595
X-GitHub-Login: keysmashes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently it's not really possible to change the contents of Firefox's `autoconfig.js`; it's hardcoded to set `general.config.filename=mozilla.cfg` and `general.config.obscure_value=0`:

https://github.com/NixOS/nixpkgs/blob/38760f86d61431987e82108a6afb672e8a236bd8/pkgs/applications/networking/browsers/firefox/wrapper.nix#L384-L385

It would be useful to be able to also set `general.config.sandbox_enabled=false`, in order to do more extensive customizations using AutoConfig (for example, switching around keyboard shortcuts) – see for example https://support.mozilla.org/en-US/questions/1235370. To achieve that right now, I have to do a really nasty hack:
```nix
{
  programs.firefox.package = pkgs.firefox.override {
    extraPrefs = ''
      EOF
      # FIXME: does not support libName != "firefox"
      echo 'pref("general.config.sandbox_enabled", false);' >> "$out/lib/firefox/defaults/pref/autoconfig.js"
      cat >> "$out/lib/firefox/mozilla.cfg" << EOF
    '';
  };
}
```
Could an input be added to `firefox` to append arbitrary additional text to `autoconfig.js`? I would much prefer to be able to do something like:
```nix
{
  programs.firefox.package = pkgs.firefox.override {
    extraAutoConfig = ''
      pref("general.config.sandbox_enabled", false);
    '';
  };
}
```
(fwiw, I believe setting that pref in `programs.firefox.preferences` has no effect.)

Relevant maintainers: @lovesegfault @mweinelt

---
GitHub: https://github.com/NixOS/nixpkgs/issues/299595
