From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] doc: include nixdoc for `lib.fetchers`
Date: Sun, 08 Dec 2024 12:42:55 +0000
Message-ID: <362453.c2525768825@nixpkgs.nixlore.dev>
In-Reply-To: <362453@nixpkgs.nixlore.dev>
References: <362453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362453#issuecomment-2525768825
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

 @GetPsyched It seems this is caused because of a rendering bug when markup is used in the description. Didn't look into the details yet.
 
 @nbraud
 
  Steps to fix this
  
  - Remove the anchor from the description:
  `description = "functions which can be reused across fetchers`
  
  - Init a new anchor in the `redirects.json`
  
  ```bash
 nix-shell doc
 redirects add-content ❬identifier❭ ❬path❭
  ```
  
  Or manually:
  
  `redirects.json`
  ```json
  "sec-functions-library-fetchers": [
    "index.html#sec-functions-library-fetchers"
  ]
  ```
  
  It seems anchors cannot be used in the description.
  
  If you need more introduction sentences or links you should be able to add them to: /lib/fetchers.nix at the start of the file (see lib/attrsets.nix for example) If you do so please convert the single line comment into a doc-comment: `/**snippets that can be shared by multiple fetchers (pkgs/build-support)  .... */` This sentence might need to be changed but i am fine of doing this in a seperate PR.
