From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] boost188: init at 1.88.0
Date: Fri, 11 Apr 2025 07:02:03 +0000
Message-ID: <397759.c2796030548@nixpkgs.nixlore.dev>
In-Reply-To: <397759@nixpkgs.nixlore.dev>
References: <397759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397759#issuecomment-2796030548
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The reason why there is a rebuild is because the patches are not applied when you use `version == "1.87"` because the version is `"1.87.0"`. This also means the PR logic is wrong. 

You should use `versionAtLeast "1.87" && versionOlder "1.88"` instead or `version == "1.87.0"`

That should fix the rebuild and we could target the master branch again
