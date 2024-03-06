From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kana: init at 1.4
Date: Wed, 06 Mar 2024 14:13:33 +0000
Message-ID: <292120.rc1514555270@nixpkgs.nixlore.dev>
In-Reply-To: <292120.rc1506374174@nixpkgs.nixlore.dev>
References: <292120@nixpkgs.nixlore.dev> <292120.rc1506374174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292120#discussion_r1514555270
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ka/kana/package.nix b/pkgs/by-name/ka/kana/package.nix
> @@ -0,0 +1,62 @@
> [...]
> +  ] ++ (with gst_all_1; [
> +    gstreamer
> +    gst-plugins-base
> +    gst-plugins-bad
> +    gst-plugins-good
> +  ]);
> +
> +  meta = with lib; {

>  You was complaining about [finalAttrs not being written convention or enforced guideline](https://github.com/NixOS/nixpkgs/pull/292120#discussion_r1506389890), but now you are arguing about `with lib;` being a consuetudinary convention and enforcing it? Please be consistent.

No, my request was consistent actually: I'm requesting **a formal discussion about whether a particular format or feature should be adopted**, and a documentation change indicating the best practice to follow (I know there is one waiting to be merged now). (And, if possible, automatically  suggested changes by CI.) Before that, I'm always going to follow the common practice in Nixpkgs, which I've always found clean and easy, but I'm not going to debate if that's the best practice.

I have long found that following some suggestions of newer modifications can be a problem: for example, when adding environment variables, although some committers think that we should always prefer `env.XXX`, there are also commiters suggesting me to remove the leading `env`. This concern also affects my opinion of this suggested change, because I have added more than 30 packages in the past year, but this is the first time I have received this request, and after receiving this request, my other PRs submitted at the same time still passed the review. So I doubt the progress of committers' discussions on these issues. 

Besides that, yes, the changes are good to go and applying them doesn't seem to introduce new problems for me.
