From: "belamu" <belamu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] WIP: python312Packages.nicegui: update postPatch to fit to changed pyproject.toml
Date: Sun, 23 Feb 2025 12:55:34 +0000
Message-ID: <383925.c2676845537@nixpkgs.nixlore.dev>
In-Reply-To: <383925@nixpkgs.nixlore.dev>
References: <383925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383925#issuecomment-2676845537
X-GitHub-Login: belamu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Indeed: in the publish workflow in. github/workflows, the version is replaced by the tag name:
```
  - name: set up Poetry
        uses: abatilo/actions-poetry@v4
      - name: get version
        run: echo "VERSION=${GITHUB_REF#refs/tags/}" >> $GITHUB_ENV
      - name: Set version
        run: poetry version ${{ env.VERSION }}
```
One solution could be to use this postPatch to change the pyproject as it was done until your change with the setuptools line. Maybe there is also something poetry-specific possible.
