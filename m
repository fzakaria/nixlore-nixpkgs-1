From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nheko: clean up
Date: Sat, 14 Sep 2024 18:02:44 +0000
Message-ID: <341831.rc1759784031@nixpkgs.nixlore.dev>
In-Reply-To: <341831.rc1759745813@nixpkgs.nixlore.dev>
References: <341831@nixpkgs.nixlore.dev> <341831.rc1759745813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341831#discussion_r1759784031
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/nh/nheko/package.nix b/pkgs/by-name/nh/nheko/package.nix
> @@ -0,0 +1,103 @@
> [...]
> +      curl
> +      kdsingleapplication
> +      libevent
> +      libsecret
> +      lmdb
> +      mtxclient
> +      nlohmann_json
> +      # See discussion at https://github.com/Nheko-Reborn/nheko/issues/1786

> unless the upstream says they are not affected by the issues that affect libolm.

I'm referencing this comment in particular: https://github.com/Nheko-Reborn/nheko/issues/1786#issuecomment-2290109907 (deepbluev7 is one of the main dev of Nheko). They are saying it's ok for their use case, so I think it's stupid to mark it as unsafe on the sole basis of a CVE about some theoretical attack.

More importantly, this decision broke an application that people rely for communications on a daily basis without any notice. Worse, it results in an obscure error message that doesn't even refer to Nheko when updating your system.
