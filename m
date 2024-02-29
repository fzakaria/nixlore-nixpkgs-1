From: "AsPulse" <AsPulse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vivaldi: allow selecting qt5 or 6 and gtk3 or 4
Date: Thu, 29 Feb 2024 04:01:46 +0000
Message-ID: <292148.r1907884742@nixpkgs.nixlore.dev>
In-Reply-To: <292148@nixpkgs.nixlore.dev>
References: <292148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292148#pullrequestreview-1907884742
X-GitHub-Login: AsPulse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Hi, I'm author of  below pull requests that started the conversation, and appereciate your awesome suggestion!!
 - #291033

However, there is a slight deviation from the original intent, which I would be happy if you consider.
Original problem which I thought is that vivaldi is not working on gtk4 **even though it has `--gtk-version=4` as a option.**
Vivaldi cannot found gtk4 manually installed by user, the only way is to include gtk4 as a dependency on the nixpkgs side.

I think we have two options:

1. So, If we decide that **the Nixpkgs side specify which gtk to use...**
    I believe that `--gtk-version-4` should be automatically added to default flags. if gtk4 selected.

2. Or as it has always been, If we decide that **the User side specify which gtk to use by flags...**
    What we should have is like...
    ```
    enableGtk3 ? true
    enableGtk4 ? false
    enableQt5 ? true
    enableQt6 ? false
    ```
    or,
    ```
    gtk ? [gtk3]
    qt ? [qt5]
    ```
    In short, the should be able to include multiple package because users may use `--gtk-version=3`, or they may use `--gtk-version-4`.

Personally, I think the latter is better, but I am not sure....
