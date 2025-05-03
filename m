From: "yzx9" <yzx9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.essentials: disable broken tests on darwin
Date: Sat, 03 May 2025 11:44:10 +0000
Message-ID: <403529.c2848585610@nixpkgs.nixlore.dev>
In-Reply-To: <403529@nixpkgs.nixlore.dev>
References: <403529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403529#issuecomment-2848585610
X-GitHub-Login: yzx9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Sigmanificient I think so because `nixpkgs-review-gha` reported [8 failures](https://github.com/yzx9/nixpkgs-review-gha/actions/runs/14810184520/job/41583963728#step:2:107) in my case.

Based on the logs, I suspect it’s caused by two tests running in parallel on a slow machine.
`python3.12-essentials-openapi` starts its tests at [L1046](https://github.com/Sigmanificient/nixpkgs-review-gha/actions/runs/14809789627/job/41583072243#step:7:1047), and `python3.13-essentials-openapi` starts at [L1071](https://github.com/Sigmanificient/nixpkgs-review-gha/actions/runs/14809789627/job/41583072243#step:7:1072), but fails immediately with the following error:

```
python3.13-essentials-openapi> >           raise TypeError("The server process did not start!")
python3.13-essentials-openapi> E           TypeError: The server process did not start!
```

is it the networking port was used by `python3.12-essentials-openapi`?
