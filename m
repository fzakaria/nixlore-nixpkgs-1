From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gogs: prefer 'umask' over 'chmod'
Date: Wed, 03 Apr 2024 12:16:36 +0000
Message-ID: <286362.rc1549619578@nixpkgs.nixlore.dev>
In-Reply-To: <286362.patch.fe007878455b@nixpkgs.nixlore.dev>
References: <286362@nixpkgs.nixlore.dev> <286362.patch.fe007878455b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286362#discussion_r1549619578
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/gogs.nix b/nixos/modules/services/misc/gogs.nix
> @@ -217,7 +217,6 @@ in
>            sed -e "s,#secretkey#,$KEY,g" \

TODO(tangentially related to this PR): we should use replace-secret instead of sed to not leak secrets in process listings.
