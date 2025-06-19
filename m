From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] workflows/pr: preparation for required status checks
Date: Thu, 19 Jun 2025 19:16:54 +0000
Message-ID: <417957.rc2157543687@nixpkgs.nixlore.dev>
In-Reply-To: <417957.rc2156719053@nixpkgs.nixlore.dev>
References: <417957@nixpkgs.nixlore.dev> <417957.rc2156719053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417957#discussion_r2157543687
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/pr.yml b/.github/workflows/pr.yml
> @@ -27,21 +48,68 @@ jobs:
> [...]
> +    # If you need to add or remove jobs from the list of required status checks, modify this list.
> +    needs:
> +      - check
> +      - lint
> +      - eval
> +      - build
> +    # WARNING: Do NOT change the name of this job, otherwise branch protection rules
> +    # will not catch it anymore. This will prevent all Pull Requests from merging.

I just had a quick look, and I was somewhat misremembering the UI. I'll hide my last comment as "outdated".

Even for checks that exist in a repo, once added they are just saved as the job name. You do get a search box that "shows" the actual job, but once saved you only have the nameThe only other metadata saved is the "integration_id", which in this case indicates that it is GitHub Actions, rather than some other App like buildbot or ofborg.

E.g. my nix-config rule looks like:
![image](https://github.com/user-attachments/assets/d3e89d93-27ff-409e-9b42-efbe8909043b)

and is exported as:
```json
"required_status_checks": [
  {
    "context": "Success",
    "integration_id": 15368
  }
]
```

For reference, the workflow job is defined as:
```yaml
check-success:
  name: Success
```

So yes, there is definitely value in the job name being somewhat unique.
