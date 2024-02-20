From: "veehaitch" <veehaitch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: github-runner: workDir doesn't work
Date: Tue, 20 Feb 2024 16:02:14 +0000
Message-ID: <289422.c1954535056@nixpkgs.nixlore.dev>
In-Reply-To: <289422@nixpkgs.nixlore.dev>
References: <289422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/289422#issuecomment-1954535056
X-GitHub-Login: veehaitch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can very much relate to the memory issue stemming from the tmpfs. That's how we solve that:

```nix
services.github-runners."a-runner" = {
    # ...
    # Use an additional `StateDirectory=` as `workDir`
    serviceOverrides.StateDirectory = [
      "github-runner/a-runner" # module default
      "github-runner-work/a-runner"
    ];
    workDir = "/var/lib/github-runner-work/a-runner";
};
```
