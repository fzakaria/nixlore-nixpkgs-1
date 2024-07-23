From: "VeilSilence" <VeilSilence@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] linuxPackages.nvidiaPackages.beta: 555.52.04 -> 560.28.03
Date: Tue, 23 Jul 2024 18:16:38 +0000
Message-ID: <329450.c2245939024@nixpkgs.nixlore.dev>
In-Reply-To: <329450@nixpkgs.nixlore.dev>
References: <329450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329450#issuecomment-2245939024
X-GitHub-Login: VeilSilence
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @VeilSilence Which kernelPackages is that? Because `linuxPackages_latest` builds fine on my side.

```nix


    hardware = {
      nvidia = {
        #package = encode-patch nvidiaPackage;
        package = config.boot.kernelPackages.nvidiaPackages.mkDriver {
          version = "560.28.03";
          sha256_64bit = "sha256-martv18vngYBJw1IFUCAaYr+uc65KtlHAMdLMdtQJ+Y=";
          sha256_aarch64 = "sha256-+u0ZolZcZoej4nqPGmZn5qpyynLvu2QSm9Rd3wLdDmM=";
          openSha256 = "sha256-asGpqOpU0tIO9QqceA8XRn5L27OiBFuI9RZ1NjSVwaM=";
          settingsSha256 = "sha256-b4nhUMCzZc3VANnNb0rmcEH6H7SK2D5eZIplgPV59c8=";
          persistencedSha256 = "sha256-MhITuC8tH/IPhCOUm60SrPOldOpitk78mH0rg+egkTE=";
        };

```

Used this override. Maybe thats why.
Edit: I should checked changes in this pull request before commenting.
My mistake, sorry for disturbance.
