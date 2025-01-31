From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] trojan-go: init at 0.10.6
Date: Fri, 31 Jan 2025 14:04:32 +0000
Message-ID: <373125.rc1937371601@nixpkgs.nixlore.dev>
In-Reply-To: <373125.rc1937330766@nixpkgs.nixlore.dev>
References: <373125@nixpkgs.nixlore.dev> <373125.rc1937330766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373125#discussion_r1937371601
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tr/trojan-go/package.nix b/pkgs/by-name/tr/trojan-go/package.nix
> @@ -0,0 +1,34 @@
> [...]
> +    repo = "trojan-go";
> +    tag = "v${version}";
> +    hash = "sha256-ZzIEKyLhHwYEWBfi6fHlCbkEImetEaRewbsHQEduB5Y=";
> +  };
> +
> +  vendorHash = "sha256-c6H/8/dmCWasFKVR15U/kty4AzQAqmiL/VLKrPtH+s4=";
> +
> +  nativeCheckInputs = [ versionCheckHook ];

Oh right. But just adding the hook here is not enough. You need to enable the install checks.

```suggestion
  nativeInstallCheckInputs = [
    versionCheckHook
  ];
  versionCheckProgramArg = [ "--version" ];
  doInstallCheck = true;
```

Also, I suspect it won't work as the current output is:
```
Trojan-Go Custom Version
Go Version: go1.23.4
OS/Arch: linux/amd64
Git Commit: Unknown Git Commit ID

Developed by PageFault (p4gefau1t)
Licensed under GNU General Public License version 3
GitHub Repository:      https://github.com/p4gefau1t/trojan-go
Trojan-Go Documents:    https://p4gefau1t.github.io/trojan-go/
```
You probably need to manually supply the version at build time (try `env.VERSION = version`).
