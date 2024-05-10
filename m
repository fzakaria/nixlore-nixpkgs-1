From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.tidalapi: fix build error; python3Packages.mpegdash: init at 0.4.0
Date: Fri, 10 May 2024 00:32:59 +0000
Message-ID: <310439.r2049048138@nixpkgs.nixlore.dev>
In-Reply-To: <310439@nixpkgs.nixlore.dev>
References: <310439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310439#pullrequestreview-2049048138
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

looks good though the commits need to be fixed up and disabling tests can be fixed (suggestion inline)

- mpegdash commits can be squashed and then re-ordered so they come before the tidalapi commit and only contain the changes that add mpegdash package.
- tidalapi commits come next and just contain changes to tidalapi package
- commit messages for python need to specify a python version to trigger ofborg automated builds. eg:

  `python311Packages.tidalapi: fix build failure`
  `python311Packages.mpegdash: init at 0.4.0`
  or to trigger python 3.11 and 3.12
  ` python31{1,2}Packages.mpegdash: init at 0.4.0`
  but most people just trigger one.
  https://github.com/NixOS/ofborg?tab=readme-ov-file#automatic-building
