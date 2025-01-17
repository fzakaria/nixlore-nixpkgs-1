From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: xcrun breaks interactive applications
Date: Fri, 17 Jan 2025 00:13:44 +0000
Message-ID: <358795.c2597165105@nixpkgs.nixlore.dev>
In-Reply-To: <358795@nixpkgs.nixlore.dev>
References: <358795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/358795#issuecomment-2597165105
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@tharakadesilva Adding the following `shellHook` to your dev shell should remove nixpkgs’s `xcrun` from your `PATH`.

```nix
shellHook = ''
  export PATH=''${PATH//'${pkgs.xcbuild.xcrun}/bin:'/}
'';
```
