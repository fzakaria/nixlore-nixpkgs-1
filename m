From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: dino
Date: Sun, 05 May 2024 15:16:54 +0000
Message-ID: <309206.c2094847602@nixpkgs.nixlore.dev>
In-Reply-To: <309206@nixpkgs.nixlore.dev>
References: <309206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/309206#issuecomment-2094847602
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actual error:
```
/build/source/build/exports/gpgme.vapi:59:23: error: 'struct _gpgme_key' has no member named 'subkeys_length1'
   59 |     public string fpr { get { return subkeys[0].fpr; } }
      |                       ^~
/build/source/plugins/openpgp/src/account_settings_entry.vala: In function 'dino_plugins_open_pgp_account_settings_entry_populate_list_store':
/build/source/plugins/openpgp/src/account_settings_entry.vala:104:30: error: 'struct _gpgme_key' has no member named 'uids_length1'
  104 |             list_store.set(iter, 0, @"$(Markup.escape_text(keys[i].uids[0].uid))\n<span font_family='monospace' font='8'>$(markup_colorize_id(keys[i].fpr, true))</span><span font='8'> </span>");
      |                              ^~
```
