From: "aij" <aij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Firefox browserpass broken in unstable
Date: Sat, 21 Oct 2023 19:27:15 +0000
Message-ID: <262600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/262600
X-GitHub-Login: aij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

After upgrading nixpks unstable and restarting Firefox around mid Oct 2023,
the browserpass extension in firefox stopped working.
It had been a while since I last restarted firefox, which makes it hard to tell when it broke exactly.

When trying to use browser pass via Ctrl-Shift-L or by clicking the browserpass icon in the toolbar I get
```
Error: Error: No such native application com.github.browserpass.native
```
Only broken on nixpkgs unstable (via nixos-unstable-small as of `2cb9af4323c64c93e8df3cae5988a53b8687ef3f`),
stable still works (nixos-23.05-small as of `0e1cff585c1a85aeab059d3109f66134a8f76935`).

### Steps To Reproduce
Steps to reproduce the behavior:
1. Set up firefox with browserpass (`programs.browserpass.enable = true; environment.systemPackages = [ pkgs.firefox ];`
2. Confirm working on nixos-23.05 or older version of unstable (eg `bfb7dfec93f3b5d7274db109f2990bc889861caf` from early September works)
3. Upgrade to latest unstable (anything that includes d3c27efa36abeb7f65cc8764d73d7805128c5386)
4. Restart firefox and try to use browserpass extension again

### Expected behavior

Browserpass extension should work and fill out username/password fields like it used to.

### Additional context

I did some debugging using older nixos generations I had

1. Sep 2 (generation 133) was working.
  * Tested via
    `/nix/store/7sdnrdvzim5mzfkyn5jdscan830i99sr-nixos-system-tobati-23.11.git.bfb7dfec93f3/sw/bin/firefox`
2. Oct 2 (generation 134) was broken.
 * Tested via
   `/nix/store/1gdxnf2q3rblj7zhw5hq7ia4jrps6d10-nixos-system-tobati-23.11.git.5d861cc17287/sw/bin/firefox`

That's a large range of commits unfortunately (including the upgrade from FF 117.0 to 118.0.1),
but manually looking for relevant commits, d3c27efa36abeb7f65cc8764d73d7805128c5386 stood out to me.

That commit added a new `programs.firefox.wrapperConfig` setting, and changed
`nixpkgs.config.firefox.enableBrowserpass = true` to `programs.firefox.wrapperConfig.enableBrowserpass = true`,
but the new setting isn't actually used anywhere.

[[[[https://github.com/NixOS/nixpkgs/blob/d3c27efa36abeb7f65cc8764d73d7805128c5386/pkgs/applications/networking/browsers/firefox/wrapper.nix#L39]]]]
still references `config.firefox`.

### Notify maintainers

@lovesegfault @mweinelt @K900

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
ivan@tobati:~$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.5.7, NixOS, 23.11 (Tapir), 23.11.git.2cb9af4323c6`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.17.0`
 - channels(root): `"nixos-21.11pre329341.9e70e9f732f"`
 - nixpkgs: `/etc/nixos/aij/unstable`

 ```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/262600
