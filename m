From: "emmanuelrosa" <emmanuelrosa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zenity - Gdk-Message: 17:02:38.640: Error 71 (Protocol error) dispatching to Wayland display.
Date: Fri, 29 Nov 2024 16:29:21 +0000
Message-ID: <358827.c2508117094@nixpkgs.nixlore.dev>
In-Reply-To: <358827@nixpkgs.nixlore.dev>
References: <358827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/358827#issuecomment-2508117094
X-GitHub-Login: emmanuelrosa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The issue seems related to a change in GTK 4.16.

In this release, GTK changed the default GSK renderer to Vulkan when using Wayland. See https://www.phoronix.com/news/GTK-4.16-Released

I tested zenity by setting GSK_RENDERER to `ngl` and it worked.

I then tested the `cairo` and `vulkan` renderers and while cairo worked vulkan, failed with the error message I reported.

What's strange about this is that Brave and NetworkManager work just fine without setting the GSK renderer.
