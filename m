From: "thecodingwizard" <thecodingwizard@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] lm_sensors: fix build, split outputs, modernize and remove perl from library closure
Date: Tue, 21 Jan 2025 19:24:05 +0000
Message-ID: <373242.rc1924256548@nixpkgs.nixlore.dev>
In-Reply-To: <373242.patch.dcd56b155a32@nixpkgs.nixlore.dev>
References: <373242@nixpkgs.nixlore.dev> <373242.patch.dcd56b155a32@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373242#discussion_r1924256548
X-GitHub-Login: thecodingwizard
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lm/lm_sensors/package.nix b/pkgs/by-name/lm/lm_sensors/package.nix
> @@ -2,41 +2,63 @@
> [...]
>    sensord ? false,
> -  rrdtool ? null,
>  }:
>  
> -assert sensord -> rrdtool != null;
> +let
> +  version = "3.6.0";
> +  tag = lib.replaceStrings [ "." ] [ "-" ] version;

Should this be "V3-6-0" rather than just "3-6-0"?

I'm getting the following error when trying to build from source:

```
trying https://github.com/lm-sensors/lm-sensors/archive/refs/tags/3-6-0.tar.gz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
curl: (22) The requested URL returned error: 404
```
