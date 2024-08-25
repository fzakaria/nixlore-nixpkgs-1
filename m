From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Alternate more flexible code owners mechanism, soon to avoid mass pings
Date: Sun, 25 Aug 2024 14:03:32 +0000
Message-ID: <336261.c2308862471@nixpkgs.nixlore.dev>
In-Reply-To: <336261@nixpkgs.nixlore.dev>
References: <336261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336261#issuecomment-2308862471
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Good point @SuperSandro2000. I agree with @Mic92 that it's probably a good tradeoff still, but in the future we can also fully or partially implement those features:
- UI indicators: Because we're not limited by GitHub anymore, we can make owners declarations very local to files/dirs, e.g. an `owner: @foo` at the top of files, or a `CODEOWNERS` file in local directories
- Blocking merges: Can be done by a GitHub action
- UI validation: Can be done with a GitHub action too, I actually set this up for another repo before: https://github.com/NixOS/org/blob/da5ea7ed87d326568db245657ad8e00b8525a816/.github/workflows/ci.yml#L24-L56

Ideally all of this would be implemented by some GitHub action out there already, but I couldn't find anything that would work for our specific case.
