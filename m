From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nheko: clean up
Date: Sat, 14 Sep 2024 18:53:39 +0000
Message-ID: <341831.rc1759790426@nixpkgs.nixlore.dev>
In-Reply-To: <341831.rc1759745813@nixpkgs.nixlore.dev>
References: <341831@nixpkgs.nixlore.dev> <341831.rc1759745813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341831#discussion_r1759790426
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

> It doesn't break anything to provide a detailed and balanced warning that specifically refers to the library's use in Matrix, points to upstream advisories, and tells the user exactly how to override it.

Yes it does, add Nheko to your system and try to rebuild it: it fails. The message is bad because it does not refers explicitely to which package is causing it (this is a more general UX problem in NixOS, though). It is also borderline incomprehensible for the average user (you need to know that your chat uses a protocol called Matrix, that Matrix uses an end-to-end encryption thing called olm, and you need to know that a side-channel is a bad thing). 

I'm not saying this because I'm angry with you or anything: I just had friends asking me what the error meant and what to do.
