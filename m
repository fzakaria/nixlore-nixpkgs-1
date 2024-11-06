From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] immich: 1.119.1 -> 1.120.1
Date: Wed, 06 Nov 2024 22:07:41 +0000
Message-ID: <354083.c2460879095@nixpkgs.nixlore.dev>
In-Reply-To: <354083@nixpkgs.nixlore.dev>
References: <354083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354083#issuecomment-2460879095
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is there a way to start the backup manually so we can run it in the test?

I think we should be able to trigger it using the following curl:

```console
$ curl -X PUT --json '{"command": "start"}' "$baseUrl/api/jobs/backupDatabase"
```

And check for completion

```console
$ curl "$baseUrl/api/jobs" | jq '.backupDatabase.jobCounts.completed > 0'
```
