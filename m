From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] cctools: 973.0.1 -> 1010.6
Date: Tue, 09 Jul 2024 03:06:47 +0000
Message-ID: <307880.rc1669598824@nixpkgs.nixlore.dev>
In-Reply-To: <307880.rc1669507888@nixpkgs.nixlore.dev>
References: <307880@nixpkgs.nixlore.dev> <307880.rc1669507888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307880#discussion_r1669598824
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/apple-source-releases/AvailabilityVersions/0001-Support-setting-an-upper-bound-on-versions.patch b/pkgs/os-specific/darwin/apple-source-releases/AvailabilityVersions/0001-Support-setting-an-upper-bound-on-versions.patch
> @@ -0,0 +1,249 @@
> [...]
> +@@ -104,12 +131,15 @@ class VersionSetDSL:
> +                 self.availability_deprecation_define_name = optionals["availability_deprecation_define_name"]
> +             if "version_define_name" in optionals:
> +                 self.availability_define_prefix = f"__{optionals['version_define_name']}_"
> +-        def add_version(self, version): return self.versions.append(version);
> ++        def add_version(self, version, threshold):
> ++            if version_older_or_equal(version, threshold):
> ++                return self.versions.append(version);

Yes, that’s intentional. It’s only updating the list of versions if they pass the filter.
