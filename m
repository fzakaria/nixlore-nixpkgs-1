From: "SirStone" <SirStone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gitea: translation is missing for task "sync_repo_licenses"
Date: Mon, 02 Jun 2025 17:23:58 +0000
Message-ID: <413172.c2931687479@nixpkgs.nixlore.dev>
In-Reply-To: <413172@nixpkgs.nixlore.dev>
References: <413172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/413172#issuecomment-2931687479
X-GitHub-Login: SirStone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've found the issue!

In my configuration there was the option [services.gitea.useWizard](https://search.nixos.org/options?channel=25.05&show=services.gitea.useWizard&from=0&size=50&sort=relevance&type=packages&query=gitea.use) to TRUE

As I switched it to FALSE the rebuild spitted out this errors:
```
 error:
 Failed assertions:
 - Exactly one of users.users.gitea.isSystemUser and users.users.gitea.isNormalUser must be set.

 - users.users.gitea.group is unset. This used to default to
 nogroup, but this is unsafe. For example you can create a group
 for this user with:
 users.users.gitea.group = "gitea";
 users.groups.gitea = {};
```

So I've followed up fixing these missing parameters, build again and the service went up without showing the original error anymore.

Thanks again for the support and pointing me to the right direction, I was taking as granted that my configuration was ok as it was working before the upgrade of the channel.

Hopefully this bug report will be useful for other people.

Cheers!
