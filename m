From: "WilliButz" <WilliButz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] atlassian-{bamboo,confluence,crowd,jira}: rm techknowlogick from maintainers for atlassian packages, nixfmt, move to pkgs/by-name
Date: Sat, 02 Nov 2024 19:21:42 +0000
Message-ID: <353049.c2453102624@nixpkgs.nixlore.dev>
In-Reply-To: <353049@nixpkgs.nixlore.dev>
References: <353049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353049#issuecomment-2453102624
X-GitHub-Login: WilliButz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>  Are you still interested in maintaining Atlassian packages?

No. I used to operate some of their services with a "server" license in the past, but have had nothing to do with them for over a year now. Atlassian discontinued the "server" license in february this year, made some final releases for them last year. The only on-premises alternative would be their "datacenter" license tier, but that is [crazy expensive / not economically viable for smaller to medium-sized companies](https://www.atlassian.com/licensing/data-center#what-does-a-new-data-center-subscription-cost).

Final "server" releases for software I know:
* Jira 9.12: https://confluence.atlassian.com/jirasoftware/jira-software-9-12-x-release-notes-1319575972.html
* Confluence 8.5: https://confluence.atlassian.com/doc/confluence-8-5-release-notes-1252010185.html
* Crowd 5.2: https://confluence.atlassian.com/crowd/crowd-5-2-release-notes-1295679821.html

> I am wondering if we should consider dropping them rather than carrying packages into 24.11 that are likely to become vulnerable during its lifespan.

I'd be all for this.
In case there really is someone still running some instance based on nixpkgs, I see at least two options for them to continue that (for whatever reason):
a. vendor the expression in their deployment, ideally updating the version to the latest release
b. reference an old nixpkgs relase

> I’m sceptical many people are even deploying these in the first place given the past update history.

Same. I just checked the packaged releases and I'm very suprised to see Jira 9.17.1 and Confluence 9.0.1 packaged on latest nixpkgs master. Neither of those releases are supported with the "server" license (see above), nor are they the latest release (not even patch release). I really hope there is no one running a production "datacenter" instance on those expressions :eyes:
