From: "jonboh" <jonboh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: openfortivpn-webview-qt: no webview spawns
Date: Sat, 22 Feb 2025 16:42:22 +0000
Message-ID: <374397.c2676298260@nixpkgs.nixlore.dev>
In-Reply-To: <374397@nixpkgs.nixlore.dev>
References: <374397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/374397#issuecomment-2676298260
X-GitHub-Login: jonboh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've been a bit into this, I'm pretty sure the core dumped issue has to do with some behavior change between QT 6.8.0 and QT 6.8.2. It seems that the app crashes after showing the help menu during the deallocation of the QApplication.
In addition the app does not properly parse the --version option (it ignores it).
The webview is only displayed when an url is provided, can you test with:
```
openfortivpn-webview 127.0.0.1
```
You should see a cant be reached error page (or if you have a valid endpoint test against that):

![Image](https://github.com/user-attachments/assets/46c0ca7a-ded4-4994-984c-54ed37c85b2d)
