From: "DanielSidhion" <DanielSidhion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-render-docs: make examples collapsible by default
Date: Thu, 04 Apr 2024 04:32:38 +0000
Message-ID: <301152.rc1550908917@nixpkgs.nixlore.dev>
In-Reply-To: <301152.rc1548937966@nixpkgs.nixlore.dev>
References: <301152@nixpkgs.nixlore.dev> <301152.rc1548937966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301152#discussion_r1550908917
X-GitHub-Login: DanielSidhion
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

I prefer to keep the specific CSS here - it's only used with the output of nrd, and we control the HTML structure there. It's expected that changes to nrd will be at least rendered so we can glance over the output, and if the CSS needs to be adapted (such as in this case), then we'll just change the CSS as well.

To explain why I'm taking this stance: this CSS file has a few rules that conflict on certain elements, and we rely on the more specific rule overriding the value of the less specific one.
As an exercise, I tried removing all the `div.book` and `div.appendix` specifiers from all the other rules as well, and some things got messed up.
I prefer keeping the specific rules because that's how the rest of the CSS is laid out, so it avoids subtle things from breaking if someone decides to change some other less-specific rule.
