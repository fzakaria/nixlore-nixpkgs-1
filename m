From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] home-assistant-custom-modules.battery_notes: init at 2.8.3
Date: Mon, 10 Feb 2025 01:10:43 +0000
Message-ID: <380571.c2646717600@nixpkgs.nixlore.dev>
In-Reply-To: <380571@nixpkgs.nixlore.dev>
References: <380571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380571#issuecomment-2646717600
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://battery-notes-data.codechimp.org/library.json isn't versioned. Instead it's downloaded at every import of the custom component: https://github.com/andrew-codechimp/HA-Battery-Notes/blob/2.8.3/custom_components/battery_notes/__init__.py#L134
After that it's re-downloaded every 24 hours: https://github.com/andrew-codechimp/HA-Battery-Notes/blob/2.8.3/custom_components/battery_notes/library_updater.py#L56
The file is stored in the same directory as the code: https://github.com/andrew-codechimp/HA-Battery-Notes/blob/main/custom_components/battery_notes/library_updater.py#L31
You could specify a [`user_library`](https://github.com/andrew-codechimp/HA-Battery-Notes/blob/2.8.3/docs/configuration.md?plain=1#L27) but it still needs to be put in that directory: https://github.com/andrew-codechimp/HA-Battery-Notes/blob/2.8.3/custom_components/battery_notes/library.py#L61
One way to fix this would be for upstream to store the file in a temporary directory or under HA's config instead.
