From: "katexochen" <katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] azure-cli-extensions.ssh: init at 2.0.5
Date: Thu, 15 Aug 2024 06:29:20 +0000
Message-ID: <334452.c2290752647@nixpkgs.nixlore.dev>
In-Reply-To: <334452@nixpkgs.nixlore.dev>
References: <334452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334452#issuecomment-2290752647
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> 1. Start a new branch cloned from `master`

No, it's totally fine to add `oschmod` in this PR, it should just be done before adding `azure-cli-extensions.ssh` (in the commit order). This way, each commit will be valid itself, while if you'd do it the other way (adding the extension first, then oschmod), the commit that adds the extension would be invalid, as it has the extension depending on a package that isn't existing at that point.

Otherwise, you plan sounds good. :) Remember that you can undo commits without loosing the changes by running 

```
git reset --soft HEAD~4
```

To sum up, expected commit history would look like this:

1. `maintainers: add gordon-bp`
2. `python3Packages.oschmod: init at 0.3.12`
3. `azure-cli-extensions.ssh: init at 2.0.5`
