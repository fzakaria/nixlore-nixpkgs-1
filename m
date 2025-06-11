From: "mynameisbogdan" <mynameisbogdan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] prowlarr: build from sources
Date: Wed, 11 Jun 2025 20:41:22 +0000
Message-ID: <413906.rc2141019786@nixpkgs.nixlore.dev>
In-Reply-To: <413906.patch.922878e11de6@nixpkgs.nixlore.dev>
References: <413906@nixpkgs.nixlore.dev> <413906.patch.922878e11de6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413906#discussion_r2141019786
X-GitHub-Login: mynameisbogdan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/prowlarr/update.py b/pkgs/by-name/pr/prowlarr/update.py
> @@ -0,0 +1,182 @@
> [...]
> +new_version = old_version
> +
> +# Note that we use Prowlarr API instead of GitHub to fetch latest stable release.
> +# This corresponds to the Updates tab in the web UI. See also
> +# https://github.com/Prowlarr/Prowlarr/blob/7d813ef97a01af0f36a2beaec32e9cd854fc67f3/src/NzbDrone.Core/Update/UpdatePackageProvider.cs
> +# https://github.com/Prowlarr/Prowlarr/blob/7d813ef97a01af0f36a2beaec32e9cd854fc67f3/src/NzbDrone.Common/Cloud/ProwlarrCloudRequestBuilder.cs
> +version_update = requests.get(
> +    f"https://prowlarr.servarr.com/v1/update/master?version={old_version}",

You'll need this argument for this particular endpoint if you want bumps between major versions as well.

```suggestion
    f"https://prowlarr.servarr.com/v1/update/master?version={old_version}&includeMajorVersion=true",
```
