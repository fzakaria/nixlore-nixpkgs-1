From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libnvidia-container: 1.9.0 -> 1.16.2
Date: Fri, 11 Oct 2024 09:28:32 +0000
Message-ID: <347867.rc1796691116@nixpkgs.nixlore.dev>
In-Reply-To: <347867.patch.60b56abc6df0@nixpkgs.nixlore.dev>
References: <347867@nixpkgs.nixlore.dev> <347867.patch.60b56abc6df0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347867#discussion_r1796691116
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

(addressing this comment is not necessary for merging)

A note on getting up-to-date: `addOpenGLRunpath` has been renamed to `addDriverRunpath` as part of the transition to opengl-agnostic names; this bit would be `${addDriverRunpath.driverLink}/lib`.

I'm not sure if we need to keep the 32-bit detection logic because:

```
❯ nix eval nixpkgs#addDriverRunpath.driverLink
"/run/opengl-driver" 
❯ nix eval nixpkgs#pkgsCross.musl32.addDriverRunpath.driverLink
"/run/opengl-driver-32"
```
