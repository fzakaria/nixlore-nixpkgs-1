From: "dblsaiko" <dblsaiko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add `libconfuse` support to `pkgs.formats`
Date: Mon, 26 May 2025 00:44:20 +0000
Message-ID: <401565.c2908216801@nixpkgs.nixlore.dev>
In-Reply-To: <401565@nixpkgs.nixlore.dev>
References: <401565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/401565#issuecomment-2908216801
X-GitHub-Login: dblsaiko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd say it's primarily the first type (whitespace separation), because that's the intended use of it, and users shouldn't need to set the section.* options because they will be autoparsed. The section.* options are primarily there so the parsing isn't some opaque logic in the module which other modules can't look at the result of. But it also doesn't hurt to keep them writable, like how you can overwrite the default mountpoint on a fileSystems.* option, in case you want to give the section a different, perhaps more meaningful, attr name.

I did think about naming it _section, but since this is not ever a key that appears in the dovecot config, I went with the more "NixOS option"-like name. Perhaps for this format it is more appropriate not to make it have a special meaning.

> Outside of the module system, a mkSection function should be provided to create a type-tagged section. Inside the module system, auto-coercion is fine (but explicitly tagged definitions should still be supported).

Right, for using this format without the module system this would be a good thing to have. But for the dovecot module I think something like that would be much less discoverable and more annoying to use, since you need to import some function from *somewhere* in lib first rather than just setting the options.

I suppose the significant difference between this and the dovecot module is that you can't always rely on having module logic available for pkgs.formats, which warratns different design decisions here.
