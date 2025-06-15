From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] workflow/labels: switch to a scheduled trigger
Date: Sun, 15 Jun 2025 08:52:51 +0000
Message-ID: <416808.rc2147496638@nixpkgs.nixlore.dev>
In-Reply-To: <416808.rc2147355086@nixpkgs.nixlore.dev>
References: <416808@nixpkgs.nixlore.dev> <416808.rc2147355086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416808#discussion_r2147496638
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/labels.yml b/.github/workflows/labels.yml
> @@ -31,57 +35,107 @@ jobs:
> [...]
> +                  run_id,
> +                  name: 'comparison'
> +                })).data.artifacts[0]
> +
> +                // Instead of checking the boolean artifact.expired, we will give us a minute to
> +                // actually download the artifact in the next step and avoid that race condition.
> +                log('Artifact expires at', artifact.expires_at)
> +                if (new Date(artifact.expires_at) < new Date().getTime() + 60 * 1000) return;

Oh man... this is another "javascript is the bash of the web" moment. Both are terribly stupid. Consider this:
```
>> new Date(10) < 11
true
>> new Date(10) > 9
true
>> new Date(10) == 10
false 
```
What? So technically this specific case works, but I agree that adding a `new Date(..)` around is much better. Especially... because I spent quite some time yesterday to figure out that I need the `.getTime()`, because consider this:
```
>> new Date() + 60 * 1000
"Sun Jun 15 2025 08:50:51 GMT+0000 (Greenwich Mean Time)60000" 
```
I somehow knew that `<` and `>` were fine for dates and integers. I did not know about `==` behaving that strangely.. and I did not know that `+` would suddenly treat it as a string either...
