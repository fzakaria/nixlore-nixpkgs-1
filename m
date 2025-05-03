From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] blender: fix darwin build, use openvdb 12; openvdb_11: drop
Date: Sat, 03 May 2025 11:48:03 +0000
Message-ID: <403854.rc2072379994@nixpkgs.nixlore.dev>
In-Reply-To: <403854.patch.a781b7fb52a0@nixpkgs.nixlore.dev>
References: <403854@nixpkgs.nixlore.dev> <403854.patch.a781b7fb52a0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403854#discussion_r2072379994
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -1356,6 +1356,7 @@ mapAliases {
>    openssl_3_0 = openssl_3; # Added 2022-06-27
>    opensycl = lib.warnOnInstantiate "'opensycl' has been renamed to 'adaptivecpp'" adaptivecpp; # Added 2024-12-04
>    opensyclWithRocm = lib.warnOnInstantiate "'opensyclWithRocm' has been renamed to 'adaptivecppWithRocm'" adaptivecppWithRocm; # Added 2024-12-04
> +  openvdb_11 = throw "'openvdb_11' has been replaced by 'openvdb'"; # Added 2025-05-03

```suggestion
  openvdb_11 = throw "'openvdb_11' has been removed in favor of the latest version"; # Added 2025-05-03
```

Since it’s not *really* the same thing. Unfortunately there’s not a lot of consistency around these messages, so not a big deal either way (plus I doubt there were many consumers of this).
