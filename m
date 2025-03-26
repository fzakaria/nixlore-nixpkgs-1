From: "TessyJames28" <TessyJames28@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Kitty reproducibility fix
Date: Wed, 26 Mar 2025 18:56:48 +0000
Message-ID: <393392.c2755465746@nixpkgs.nixlore.dev>
In-Reply-To: <393392@nixpkgs.nixlore.dev>
References: <393392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393392#issuecomment-2755465746
X-GitHub-Login: TessyJames28
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello SigmaSquadron

I am sorry I didn't reach out to you to communicate. However, this is my first time working on OpenSource and I stated that on my application. I also ran the text I indicated for except for 1 and I didn't mark it. The one that tested other package dependencies and that's because it uses nix-env and that has refused to work on my PC despite different configuration.

Back to the reasons for the edit.
First diffoscope generated a lot of man pages. About 50 and each had the same issue which was timestamp. Was pretty easy to read those. I had to search for the file that was generating them which led me to the darwin. I used the SOURCE_DATA_EPOCH as recommended on nix reproducibility documentation. And it fixed it.

After rebuilding, there was then the html documents that always had extra white space or generate extra text which the sphinx file generate. Yes, I used AI to analyze the binary files and understand the jumps. I used SPHINXOPTS env for strict document generation.

The sorting was done because kitty.fish was reordering the file outputs. The documentation recommended sorting the files as one of the solution to resolve it which I implemented. 

I added the LC_ALL, and TZ because of the html document generation. The extra spaces and characters generated which LC_ALL and TZ helps with UTF-8 encoding. I added PYTHONHASHSEED because of the __pycache__ files that had hash issues.

I ran the test I marked. I rebuilt several times and saved the result in different variable which I compared. The unittest had 153 test which passed and 2-skipped. Then per the documentation, I ran the test package test. and those are the text I indicated.

I haven't worked in OpenSource before and I indicated so on my application. I admit I went and did it alone. I reached out to you last week Saturday and told you I will be starting on Monday and will be coming to you if I have a question. You told me every thing I needed to contribute and make my PR is on the documentation. With that, I assumed it's something I can figure out on my own. I did wanted to reach out on Tuesday when I was stuck but decided to explore every options before I can disturb any of the mentor. And the test did ran on my PC and passed. Before I decided to push. 

Give me another chance and I will communicate better. Also based on nixOS outreachy landing, the issues where attributed as a starting points and I assume they are something I can handle on my own. Give a second chance to communicate better please.

Thanks
