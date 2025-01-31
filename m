From: "provokateurin" <provokateurin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Limited number of Nextcloud apps available
Date: Fri, 31 Jan 2025 11:52:12 +0000
Message-ID: <332780.c2627027215@nixpkgs.nixlore.dev>
In-Reply-To: <332780@nixpkgs.nixlore.dev>
References: <332780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/332780#issuecomment-2627027215
X-GitHub-Login: provokateurin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I assume these get rotated out of our package set when they don't update appinfo/info.xml anymore

If they are not maintained then they are not going to update the compatible server versions and therefore will disappear at some point when the latest release doesn't even match the lowest supported server version anymore.

> Is there another way to derive that an app is unmaintained from the metadata

I don't think so, only other way that I could imagine is checking if the repo is archived when it is on GH.

> Is there any way to find out if something has external dependencies (even if these get magically installed by default) in some of the appstore metadata

No, unfortunately not :/ I think the majority of apps work without any external depedency that isn't some kind of online service that is not self-hostable.

> Also, what's the growth rate of Nextcloud the appstore btw? If we're talking about <3 new apps per update from us we'd have to check for external dependencies, I might be OK with that

I think it's more than that, but also fluctuates a lot. One way to have an estimate is to look at https://github.com/nextcloud/app-certificate-requests since every new app needs such a certificate.
[2024: 62 new apps](https://github.com/nextcloud/app-certificate-requests/pulls?q=is%253Apr+is%253Amerged+merged%253A2024-01-01..2024-12-31+)
[2023: 86 new apps](https://github.com/nextcloud/app-certificate-requests/pulls?q=is%3Apr+is%3Amerged+merged%3A2023-01-01..2023-12-31+)
[2022: 75 new apps](https://github.com/nextcloud/app-certificate-requests/pulls?q=is%3Apr+is%3Amerged+merged%3A2022-01-01..2022-12-31+)
[2021: 65 new apps](https://github.com/nextcloud/app-certificate-requests/pulls?q=is%3Apr+is%3Amerged+merged%3A2021-01-01..2021-12-31+)
This looks like a relatively stable rate, between 60 and 90 new apps per year.

Given that we will only be able to automatically add apps that use the SPDX identifiers, we can still manually check all new ones since that migration will also be slow and probably a lot of apps will never migrate.
Unfortunately I don't think we can automate the testing for this a lot, since every app is different. Installing and enabling an app doesn't guarantee that it will actually work in the end.
