From: "tjkeller-xyz" <tjkeller-xyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Fix Xf86videointel driver immediate crash on NixOS (Mesa Patch Backport)
Date: Sat, 01 Feb 2025 01:33:01 +0000
Message-ID: <378393.c2628668519@nixpkgs.nixlore.dev>
In-Reply-To: <378393@nixpkgs.nixlore.dev>
References: <378393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378393#issuecomment-2628668519
X-GitHub-Login: tjkeller-xyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Im not sure. I am currently submitting a merge request on mesas gitlab. The issue had only been observed on NixOS as far as I can tell, and was much reported here until the xf86videointel driver was simply removed for causing issues. There really wasnt much demand to fix it since it people using newer intel gpus can just use modesetting instead.

 Other distributions work just fine with the intel driver even with newer versions of Mesa. But the patch that was added in 24.2.2 (linked above) is clearly the culprit and seems to cause the crash because the check for a 'null config' was removed (almost seemingly by accident).
