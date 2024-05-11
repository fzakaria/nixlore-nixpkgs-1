From: "FlorianFranzen" <FlorianFranzen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pcscd NOT authorized for action: access_pcsc
Date: Sat, 11 May 2024 09:04:59 +0000
Message-ID: <290926.c2105645947@nixpkgs.nixlore.dev>
In-Reply-To: <290926@nixpkgs.nixlore.dev>
References: <290926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/290926#issuecomment-2105645947
X-GitHub-Login: FlorianFranzen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The fix is still in [staging next](https://nixpk.gs/pr-tracker.html?pr=308884), so if you can not wait that long and are willing to rebuild quite a few packages, this overlay should work:
```nix
final: prev: 

{
  pcsclite = prev.pcsclite.overrideAttrs (old: {
    postPatch = ''
      substituteInPlace src/libredirect.c src/spy/libpcscspy.c \
        --replace-fail "libpcsclite_real.so.1" "$lib/lib/libpcsclite_real.so.1"
    '';
  });
}
```
