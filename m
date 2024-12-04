From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Use GHA eval to assign rebuild labels
Date: Wed, 04 Dec 2024 08:39:19 +0000
Message-ID: <359704.c2516558758@nixpkgs.nixlore.dev>
In-Reply-To: <359704@nixpkgs.nixlore.dev>
References: <359704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359704#issuecomment-2516558758
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ofborg used to assign "rebuild: 1" labels too, instead of just "1-10". I had a look and it seems somewhat tricky to add onto the existing script.

It would be just this, right?
```diff
+      elif .value == 1 then
+        "1"
       elif .value <= 10 then
-        "1-10"
+        "2-10"
```
I don't think we need multiple labels, like ofborg does, in this case.
