From: "felixsinger" <felixsinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] redmine: 5.1.4 -> 5.1.5
Date: Sat, 21 Dec 2024 05:51:29 +0000
Message-ID: <365684.c2558011878@nixpkgs.nixlore.dev>
In-Reply-To: <365684@nixpkgs.nixlore.dev>
References: <365684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365684#issuecomment-2558011878
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > For whatever reason mariadb is unable to start :/
> 
> any success resolving that?

Fixed it. x86_64-linux needed to be removed from bundler platforms. Added a line to the update script. That messed up the gems. I feel like the list gets longer and longer :D


> > The following vulnerabilities remain:
> 
> since we're vendoring those dependencies into `redmine` it sounds like we should add the following to `meta`:
> 
> ```
> knownVulnerabilities = [ "CVE-2024-54133" "GHSA-r95h-9x8f-r3f7" ];
> ```

With that the tests aren't executed as "insecure" packages need to be allowed.
