From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fontforge: move to by-name, improve on Darwin and no Python
Date: Thu, 02 Jan 2025 16:22:28 +0000
Message-ID: <367807.c2568033044@nixpkgs.nixlore.dev>
In-Reply-To: <367807@nixpkgs.nixlore.dev>
References: <367807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367807#issuecomment-2568033044
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I haven't been able to build fontforge on aarch64-staging on Darwin due to a build failure earlier with libarchive. I'm going to try to cherry-pick the commits onto master and do a build to see if I can get around that.

Edit: that worked and I do reproduce the test failure... and yes, it's related to the `wrapProgram` call introduced in 06fc75a3a4424d3748521a3c12e156845f336745. When I remove the `wrapProgram`, the `dejavu_fonts` build succeeds.
