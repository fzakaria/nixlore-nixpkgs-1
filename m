From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ceph: fix build
Date: Fri, 26 Jul 2024 17:21:01 +0000
Message-ID: <325059.rc1693375836@nixpkgs.nixlore.dev>
In-Reply-To: <325059.patch.c4cdd4aaa38c@nixpkgs.nixlore.dev>
References: <325059@nixpkgs.nixlore.dev> <325059.patch.c4cdd4aaa38c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325059#discussion_r1693375836
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/ceph/default.nix b/pkgs/tools/filesystems/ceph/default.nix
> @@ -318,6 +318,11 @@ in rec {
>      pname = "ceph";
>      inherit src version;
>  
> +    postPatch = ''
> +      substituteInPlace cmake/modules/Finduring.cmake \
> +        --replace-fail "liburing.a liburing" "uring"

Fix is in upstream Ceph for Ceph 19 (unreleased): https://github.com/ceph/ceph/commit/670118abfb9ef6135972a56514173e72b64ef8f4
