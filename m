From: "sjoerdtimmer" <sjoerdtimmer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: IMAP error: unexpected EOF when syncing but not when listing
Date: Wed, 30 Oct 2024 19:27:31 +0000
Message-ID: <352446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/352446
X-GitHub-Login: sjoerdtimmer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
I can list the folders but not sync. This suggests that authentication and ssl handshake are all correct.
I do not have direct control over the imap server in case, but it is zoho, a large mail provider.

### Steps To Reproduce
Steps to reproduce the behavior:
```
$ mbsync -V -l zoho
$ mbsync -V --pull zoho
```
### Expected behavior
The mail to sync

### Screenshots
```
INBOX
All Mail
Drafts
Important
Sent
Spam
Starred
Templates
Trash
```
```
Reading configuration file /home/sjoerd/.mbsyncrc
Channel zoho
Opening far side store zoho-remote...
Resolving imappro.zoho.eu...
Opening near side store zoho-local...
Connecting to imappro.zoho.eu (185.230.212.25:993)...
Connection is now encrypted
Logging in...
Authenticating with SASL mechanism PLAIN...
Opening far side box INBOX...
Opening near side box INBOX...
Loading far side box...
Loading near side box...
near side: 406 messages, 253 recent
far side: 1212 messages, 1212 recent
Synchronizing...
IMAP error: unexpected EOF from imappro.zoho.eu (185.230.212.25:993)
Processed 1 box(es) in 1 channel(s),
pulled 3 new message(s) and 0 flag update(s),
pushed 0 new message(s) and 0 flag update(s).
```
### Additional context
The relevant section of the config:
```
IMAPAccount zoho
Host imappro.zoho.eu
Port 993
User <redacted>
TLSType IMAPS
PassCmd "gpg --quiet --decrypt ~/.mbsync-pw-zoho.gpg"

IMAPStore zoho-remote
Account zoho

MaildirStore zoho-local
Path ~/mail/zoho/
Inbox ~/mail/zoho/INBOX
SubFolders Verbatim

Channel zoho
Far :zoho-remote:
Near :zoho-local:
Patterns * !Archives
Create Both
Expunge None
SyncState *
```
### Metadata
Archlinux, all up to date as of today.
isync version 1.5.0
(don't know what nix-shell and nix-info refer to)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/352446
