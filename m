From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] quickjs: 2021-12-09 -> 2024-01-13
Date: Sun, 10 Mar 2024 15:46:24 +0000
Message-ID: <287456.rc1518884536@nixpkgs.nixlore.dev>
In-Reply-To: <287456.patch.5d9273922a04@nixpkgs.nixlore.dev>
References: <287456@nixpkgs.nixlore.dev> <287456.patch.5d9273922a04@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287456#discussion_r1518884536
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/quickjs/default.nix b/pkgs/development/interpreters/quickjs/default.nix
> @@ -6,20 +6,19 @@
> [...]
> -    owner = "bellard";
> -    repo = pname;
> -    rev = "daa35bc1e5d43192098af9b51caeb4f18f73f9f9";
> -    hash = "sha256-BhAsa8tumCQ4jK/TbRbptj2iOIUFFjU1MQYdIrDMpko=";
> +  src = fetchTarball {
> +    name = "quickjs-${version}";
> +    url = "https://bellard.org/quickjs/quickjs-${version}.tar.xz";
> +    sha256 = "1wkp29f0ksk51l56jbf5gz0qw789fwiqxc83wxvpwmm20cjiha4a";

```suggestion
  src = fetchurl {
    url = "https://bellard.org/quickjs/quickjs-${version}.tar.xz";
    hash = "sha256-PEv4+JW/pUvrSGyNEhgRJ3Hs/FrDvhA2hR70FWghLgM=";
```
