From: "iosmanthus" <iosmanthus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] follow: 0.0.1-alpha.17 -> 0.2.0-beta.2
Date: Wed, 13 Nov 2024 06:11:47 +0000
Message-ID: <351831.rc1839511761@nixpkgs.nixlore.dev>
In-Reply-To: <351831.rc1838254483@nixpkgs.nixlore.dev>
References: <351831@nixpkgs.nixlore.dev> <351831.rc1838254483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351831#discussion_r1839511761
X-GitHub-Login: iosmanthus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fo/follow/package.nix b/pkgs/by-name/fo/follow/package.nix
> @@ -30,22 +30,25 @@ stdenv.mkDerivation rec {
> [...]
>      VITE_SENTRY_DSN = "https://e5bccf7428aa4e881ed5cb713fdff181@o4507542488023040.ingest.us.sentry.io/4507570439979008";
> -    VITE_BUILD_TYPE = "production";
> -    VITE_POSTHOG_KEY = "phc_EZGEvBt830JgBHTiwpHqJAEbWnbv63m5UpreojwEWNL";
> +    VITE_OPENPANEL_CLIENT_ID = "0e477ab4-d92d-4d6e-b889-b09d86ab908e";
> +    VITE_OPENPANEL_API_URL = "https://openpanel.follow.is/api";
> +    VITE_FIREBASE_CONFIG = ''
> +      {"apiKey":"AIzaSyDuM93019tp8VI7wsszJv8ChOs7b1EE5Hk","authDomain":"follow-428106.firebaseapp.com","projectId":"follow-428106","storageBucket":"follow-428106.appspot.com","messagingSenderId":"194977404578","appId"":"1:194977404578:web:1920bb0c9ea5e2373669fb","measurementId":"G-SJE57D4F14"}
> +    '';

@FliegendeWurst PTAL. I have refactored this config by adopting `builtins.toJSON`.
