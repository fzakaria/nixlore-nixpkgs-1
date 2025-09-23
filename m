From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] postal: init at 3.5.0; nixos/postal: init module
Date: Tue, 23 Sep 2025 18:22:27 +0000
Message-ID: <388939.rc2373125601@nixpkgs.nixlore.dev>
In-Reply-To: <388939.patch.e0492d8a3174@nixpkgs.nixlore.dev>
References: <388939@nixpkgs.nixlore.dev> <388939.patch.e0492d8a3174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388939#discussion_r2373125601
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/po/postal/update.py b/pkgs/by-name/po/postal/update.py
> @@ -0,0 +1,91 @@
> [...]
> +class PostalRepo:
> +    def __init__(self, owner: str = "postalserver", repo: str = "postal"):
> +        self.owner = owner
> +        self.repo = repo
> +
> +    @property
> +    def latest_tag(self) -> str:
> +        r = requests.get(

That should optionally take a GITHUB_TOKEN to avoid rate limits
