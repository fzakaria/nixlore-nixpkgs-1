From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libsForQt5.qmltermwidget: Fetch patch to Lomiri's patch series
Date: Sun, 14 Jan 2024 22:27:33 +0000
Message-ID: <275475.r1820311708@nixpkgs.nixlore.dev>
In-Reply-To: <275475@nixpkgs.nixlore.dev>
References: <275475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275475#pullrequestreview-1820311708
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

so looking at the patch, other than i am not familiar with the codebase, is that it sets the owner on every call -- seems ideally that would happen just once when the instance is created.

i suppose that this is a read / write object and if there is concurrent access that is gated elsewhere, but if it is supposed to be just read-only (and not returned as const)
```
QQmlEngine::setObjectOwnership(instance, QQmlEngine::CppOwnership);
```
as long as that is just writing the same data to the same location without side effects, that seems fine to me.
