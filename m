From: "liberodark" <liberodark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ntfy-sh: 2.12.0 -> 2.13.0
Date: Fri, 11 Jul 2025 14:09:56 +0000
Message-ID: <424251.r3010485205@nixpkgs.nixlore.dev>
In-Reply-To: <424251@nixpkgs.nixlore.dev>
References: <424251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424251#pullrequestreview-3010485205
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi,

Just a little change : 
`buildGoModule rec {` to `buildGoModule (finalAttrs: {`

And : 

```
meta = with lib; {
    description = "Send push notifications to your phone or desktop via PUT/POST";
    homepage = "https://ntfy.sh";
    license = licenses.asl20;
    maintainers = with maintainers; [
      arjan-s
      fpletz
    ];
  };
  ```
  
  To 
  
  ```
  meta = {
    description = "Send push notifications to your phone or desktop via PUT/POST";
    homepage = "https://ntfy.sh";
    license = lib.licenses.asl20;
    maintainers = with lib.maintainers; [
      arjan-s
      fpletz
    ];
  };
  ```
  
Also can you add diff ?

Best Regards
