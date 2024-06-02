From: "jbedo" <jbedo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] (rPackages.buildRPackage): bypass requireX on darwin (macOS) platforms
Date: Sun, 02 Jun 2024 23:53:59 +0000
Message-ID: <316086.r2092630383@nixpkgs.nixlore.dev>
In-Reply-To: <316086@nixpkgs.nixlore.dev>
References: <316086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316086#pullrequestreview-2092630383
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Thanks for the contribution, however I don't think this is the right solution to the problem. These packages require a graphics device during the installation. This is provided for on linux by xvfb, on other platforms something else has to act as the graphics device, simply removing the dependency will not result in a working package. We'd need to find an alternative to xvfb for darwin and test it.

Also, please don't reformat the code.
