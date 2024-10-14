From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: localsend: fails to launch
Date: Mon, 14 Oct 2024 15:43:43 +0000
Message-ID: <348345.c2411636211@nixpkgs.nixlore.dev>
In-Reply-To: <348345@nixpkgs.nixlore.dev>
References: <348345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/348345#issuecomment-2411636211
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Good to hear, I believe this issue was found because recent Flutter versions are having changes to the view stuff to handle multiview applications. Likely was using `gtk_widget_show` on the window in the past inside the view class. The Linux Flutter application template does use `gtk_widget_show` around where the window or view is grabbed so as long as applications don't change that part, it should be fine.

I don't have time to make a PR until later today but if someone wishes to, I can at least review it before I have time to make one. Fun fact, a change I removed for Yubioauth Flutter can be dropped in:

```
substituteInPlace linux/my_application.cc \
      --replace-fail "gtk_widget_realize(GTK_WIDGET(window));" "gtk_widget_show(GTK_WIDGET(window));"
```
