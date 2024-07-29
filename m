From: "Bot-wxt1221" <Bot-wxt1221@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] todesk: init at 4.7.2.0
Date: Mon, 29 Jul 2024 23:54:28 +0000
Message-ID: <310474.c2257210077@nixpkgs.nixlore.dev>
In-Reply-To: <310474@nixpkgs.nixlore.dev>
References: <310474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310474#issuecomment-2257210077
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@gador @SuperSandro2000  I use root here because other user can't access Xauthority. It only works great under root. Or the remote desktop can't be viewed correctly. To be safer, we should give less capbility to todesk anyway.

Also, todesk can transfer files from different devices. We should provide an option for user to choose what files they want for todesk services and desktop application.

UPD：Xauthority is at 0600.

It only find Xauthority when connecting. It list all process by ps and find Todesk desktop application's user and find Xauthority here. If nothing was found, fallback to root.(Only happen when starting computer)

And be careful that when logging into another user. It won't restarted automatically.

I don't know what to do but migrate this module to a user services and only start when starting.

I'm request help from the developer.
