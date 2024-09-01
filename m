From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_[24.05]_backport_gradle:_8.7_=E2=86=92_8.8?=
Date: Sun, 01 Sep 2024 11:28:36 +0000
Message-ID: <338608.c2323298071@nixpkgs.nixlore.dev>
In-Reply-To: <338608@nixpkgs.nixlore.dev>
References: <338608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338608#issuecomment-2323298071
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for explaining your needs.

The purpose of the stable channel is to not change significantly (outside of where it is necessary) for its entire support timeframe. If you require new versions of software in <6 months after they become available, you should therefore not use a stable channel.

If you are closer to the bleeding edge than a stable software distribution allows, I'd recommend you to pin a revision of nixpkgs-unstable and bump it frequently. It is the branch where all updates happen as soon as possible (on a best-effort basis) and is arguably better supported than the stable channel but may introduce breaking changes (such as this one) at any time.
For dev purposes, you can simply move your pin whenever it's convenient and, should something break, simply keep the previous pin until the issue is resolved.

The primary reason for blocking this bump is that, as a general purpose software distribution, we need to care for a lot more than react-native functioning; lots of our packages depend on gradle. Glancing over the original PR, there were mentions of at least one dependant packages breaking due to this change and many updates to dependant packages that make them compatible with gradle 8.8 may not have existed before branch-off in May.

The onus is now on you to convince me (or any other person with merge privileges) that this change will not break dependant packages.

On unstable, that bar is quite a bit lower as breaking changes are expected and it's often not logistically possible to figure out whether a change breaks anything.
On stable however, breaking changes should ideally *never* happen.

In case of doubt (current case), I opt to not let this pass.

As I said though, this backport shouldn't be necessary for your purposes.

If you really must have gradle 8.8 in the stable channel however, it would be permissible to add it as a separate top-level attribute (e.g. `gradle_8_8`) because the actual problem in this PR is that you're changing the definition of the `gradle` that other packages depend on. With a separate top-level attribute that no other package depends on, that problem would not exist.
(You could simply copy-paste the gradle package definition in this case. We don't really care about maintainability of stable-only changes as the stable channel maintanence will end in 3 months.)
