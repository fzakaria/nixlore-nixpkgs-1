From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libnvidia-container: 1.9.0 -> 1.16.2
Date: Fri, 11 Oct 2024 11:43:03 +0000
Message-ID: <347867.rc1796839050@nixpkgs.nixlore.dev>
In-Reply-To: <347867.rc1796691116@nixpkgs.nixlore.dev>
References: <347867@nixpkgs.nixlore.dev> <347867.rc1796691116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347867#discussion_r1796839050
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libnvidia-container/fix-library-resolving.patch b/pkgs/by-name/li/libnvidia-container/fix-library-resolving.patch
> @@ -52,14 +56,25 @@ index 38bab05..e1abc89 100644
>  -                        }
>  -                        break;
>  -                }
> ++        for (size_t j = 0; j < size; ++j) {
> ++                snprintf(dir, 100, "/run/opengl-driver%s/lib",
> ++                    arch == LD_I386_LIB32 ? "-32" : "");

Yes, a common pattern is to use `substituteAll` (like in the patch I linked)
