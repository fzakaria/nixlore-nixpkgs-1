From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.av: fix build
Date: Tue, 16 Jul 2024 18:18:32 +0000
Message-ID: <327626.c2231530783@nixpkgs.nixlore.dev>
In-Reply-To: <327626@nixpkgs.nixlore.dev>
References: <327626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327626#issuecomment-2231530783
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In this current PR it’s like 16 MiB of samples and one bash script to keep them updated in case they add more; I think it’s fine. The overhead was manually disabling every test that wants a sample file, which should no longer be necessary. There’s upstream issues at https://github.com/PyAV-Org/PyAV/issues/623 and https://github.com/PyAV-Org/PyAV/issues/955 (hi @mweinelt).

At some point it might be nice to run the full FATE test suite against our FFmpeg builds, really, at which point we’d have to start thinking about size.
