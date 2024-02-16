From: "tomodachi94" <tomodachi94@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] borgmatic: 1.8.1 -> 1.8.8
Date: Fri, 16 Feb 2024 19:10:22 +0000
Message-ID: <264104.r1885826368@nixpkgs.nixlore.dev>
In-Reply-To: <264104@nixpkgs.nixlore.dev>
References: <264104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264104#pullrequestreview-1885826368
X-GitHub-Login: tomodachi94
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Looks good. However, the recommended way to add optional dependencies is through `passthru.optional-dependencies`.

You probably want to add this below `propagatedBuildInputs`:

```nix
passthru.optional-dependencies = {
  apprise = with python3Packages; [ apprise ];
};
```
