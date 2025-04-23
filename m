From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] equicord: 1.11.4 -> 2025-04-23
Date: Wed, 23 Apr 2025 13:26:28 +0000
Message-ID: <400097.r2787318412@nixpkgs.nixlore.dev>
In-Reply-To: <400097@nixpkgs.nixlore.dev>
References: <400097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400097#pullrequestreview-2787318412
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For the commit message and PR title I'd prefer the usual `equicord: 1.11.4 -> 2025-04-23`. The description and comments already describe the reason for the new versioning scheme.

We should probably also change the updateScript to ensure it only picks up versions with this scheme, i.e.:

```
passthru.updateScript = nix-update-script {
  extraArgs = [
    "--version-regex"
    "^\d{4}-\d{2}-\d{2}$"
  ];
};
```
