From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-render-docs: make examples collapsible by default
Date: Wed, 03 Apr 2024 05:35:18 +0000
Message-ID: <301152.rc1548937966@nixpkgs.nixlore.dev>
In-Reply-To: <301152.patch.2ce2079e4d82@nixpkgs.nixlore.dev>
References: <301152@nixpkgs.nixlore.dev> <301152.patch.2ce2079e4d82@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301152#discussion_r1548937966
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/style.css b/doc/style.css
> @@ -347,6 +347,22 @@ div.appendix div.example {
>      margin-top: 1.5em;
>  }
>  
> +div.book div.example details,
> +div.appendix div.example details {

Your CSS assumes a very specific HTML structure. If the HTML changes, such as adding another parent div this will break.
Id suggest '.example details' 
which targets all details with a parent of class .example
this would allow other parents as well. making it more resistent to potential future changes.
