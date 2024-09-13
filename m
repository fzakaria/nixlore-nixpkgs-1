From: "PassiveLemon" <PassiveLemon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wivrn: init at 0.19
Date: Fri, 13 Sep 2024 04:24:42 +0000
Message-ID: <316975.c2348007139@nixpkgs.nixlore.dev>
In-Reply-To: <316975@nixpkgs.nixlore.dev>
References: <316975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316975#issuecomment-2348007139
X-GitHub-Login: PassiveLemon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updated the package postUnpack to fix an issue where "theirMonadoRev" becomes incorrect due to a change in the CMakeLists.txt file.

From:
`grep -A1 "https://gitlab.freedesktop.org/monado/monado" ${finalAttrs.src.name}/CMakeLists.txt | tail -n1 | sed 's/.*GIT_TAG\s*//'`
To:
`grep "GIT_TAG" ${finalAttrs.src.name}/CMakeLists.txt | awk '{print $2}'`
