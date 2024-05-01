From: "nim65s" <nim65s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mcontrolcenter: init at 0.4.1
Date: Wed, 01 May 2024 22:18:20 +0000
Message-ID: <306216.rc1586882240@nixpkgs.nixlore.dev>
In-Reply-To: <306216.r2034544314@nixpkgs.nixlore.dev>
References: <306216@nixpkgs.nixlore.dev> <306216.r2034544314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306216#discussion_r1586882240
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/mcontrolcenter/default.nix b/pkgs/os-specific/linux/mcontrolcenter/default.nix
> @@ -0,0 +1,65 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "dmitry-s93";
> +    repo = "MControlCenter";
> +    rev = "f04ca9878f0ccfa5ea849a3bd17bcb79a5f52a0a";
> +    hash = "sha256-SV78OVRGzy2zFLT3xqeUtbjlh81Z97PVao18P3h/8dI=";
> +  };
> +
> +  patches = [ ./modprobe.patch ];

```suggestion
  postPatch = ''
    substituteInPlace src/helper/helper.cpp \
      --replace-warn "/usr/sbin/modprobe" "${kmod}/bin/modprobe
  '';
```
