From: "alarsyo" <alarsyo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: paperless-ngx
Date: Sat, 15 Mar 2025 16:59:31 +0000
Message-ID: <361006.c2726785086@nixpkgs.nixlore.dev>
In-Reply-To: <361006@nixpkgs.nixlore.dev>
References: <361006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/361006#issuecomment-2726785086
X-GitHub-Login: alarsyo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm getting a real test failure when building on my machine now:

`
=================================== FAILURES ===================================
________________________ TestMail.test_error_skip_rule _________________________

self = <paperless_mail.tests.test_mail.TestMail testMethod=test_error_skip_rule>

    def test_error_skip_rule(self):
        account = MailAccount.objects.create(
            name="test2",
            imap_server="",
            username="admin",
            password="secret",
        )
        _ = MailRule.objects.create(
            name="testrule",
            account=account,
            action=MailRule.MailAction.MOVE,
            action_parameter="spam",
            filter_subject="Claim",
            order=1,
            folder="uuuhhhh",
        )
        _ = MailRule.objects.create(
            name="testrule2",
            account=account,
            action=MailRule.MailAction.MOVE,
            action_parameter="spam",
            filter_subject="Claim",
            order=2,
        )

        self.mail_account_handler.handle_mail_account(account)
        self.mailMocker.apply_mail_actions()

>       self.assertEqual(len(self.mailMocker.bogus_mailbox.messages), 2)
E       AssertionError: 1 != 2

src/paperless_mail/tests/test_mail.py:1093: AssertionError
----------------------------- Captured stderr call -----------------------------
[2025-03-15 15:56:04,819] [ERROR] [paperless_mail] Unable to access folder uuuhhhh, attempting folder listing
[2025-03-15 15:56:04,819] [ERROR] [paperless_mail] Exception during folder listing, unable to provide list folders: 'BogusFolderManager' object has no attribute 'list'
[2025-03-15 15:56:04,819] [ERROR] [paperless_mail] Rule test2.testrule: Error while processing rule: Rule test2.testrule: Folder uuuhhhh does not exist in account test2
Traceback (most recent call last):
  File "/build/source/src/paperless_mail/mail.py", line 601, in _handle_mail_rule
    M.folder.set(folder)
  File "/build/source/src/paperless_mail/tests/test_mail.py", line 54, in set
    raise MailboxFolderSelectError(None, "uhm")
imap_tools.errors.MailboxFolderSelectError: <exception str() failed>

The above exception was the direct cause of the following exception:

Traceback (most recent call last):
  File "/build/source/src/paperless_mail/mail.py", line 564, in handle_mail_account
    total_processed_files += self._handle_mail_rule(
                             ^^^^^^^^^^^^^^^^^^^^^^^
  File "/build/source/src/paperless_mail/mail.py", line 615, in _handle_mail_rule
    raise MailError(
paperless_mail.mail.MailError: Rule test2.testrule: Folder uuuhhhh does not exist in account test2
------------------------------ Captured log call -------------------------------
DEBUG    paperless_mail:mail.py:462 Skipping mail preprocessor MailMessageDecryptor
DEBUG    paperless_mail:mail.py:526 Processing mail account test2
DEBUG    paperless_mail:mail.py:549 GMAIL Label Support: False
DEBUG    paperless_mail:mail.py:550 AUTH=PLAIN Support: False
DEBUG    paperless_mail:mail.py:554 Account test2: Processing 2 rule(s)
DEBUG    paperless_mail:mail.py:600 Rule test2.testrule: Selecting folder spam
DEBUG    paperless_mail:mail.py:600 Rule test2.testrule: Selecting folder uuuhhhh
ERROR    paperless_mail:mail.py:603 Unable to access folder uuuhhhh, attempting folder listing
ERROR    paperless_mail:mail.py:610 Exception during folder listing, unable to provide list folders: 'BogusFolderManager' object has no attribute 'list'
ERROR    paperless_mail:mail.py:570 Rule test2.testrule: Error while processing rule: Rule test2.testrule: Folder uuuhhhh does not exist in account test2
Traceback (most recent call last):
  File "/build/source/src/paperless_mail/mail.py", line 601, in _handle_mail_rule
    M.folder.set(folder)
  File "/build/source/src/paperless_mail/tests/test_mail.py", line 54, in set
    raise MailboxFolderSelectError(None, "uhm")
imap_tools.errors.MailboxFolderSelectError: <exception str() failed>

The above exception was the direct cause of the following exception:

Traceback (most recent call last):
  File "/build/source/src/paperless_mail/mail.py", line 564, in handle_mail_account
    total_processed_files += self._handle_mail_rule(
                             ^^^^^^^^^^^^^^^^^^^^^^^
  File "/build/source/src/paperless_mail/mail.py", line 615, in _handle_mail_rule
    raise MailError(
paperless_mail.mail.MailError: Rule test2.testrule: Folder uuuhhhh does not exist in account test2
DEBUG    paperless_mail:mail.py:600 Rule test2.testrule2: Selecting folder spam
DEBUG    paperless_mail:mail.py:600 Rule test2.testrule2: Selecting folder INBOX
DEBUG    paperless_mail:mail.py:622 Rule test2.testrule2: Searching folder with criteria (SINCE 13-Feb-2025 SUBJECT "Claim")
DEBUG    paperless_mail:mail.py:682 Rule test2.testrule2: Processing mail Claim your $10M price now! from amazon@amazon-some-indian-site.org with 1 attachment(s)
INFO     paperless_mail:mail.py:808 Rule test2.testrule2: Consuming attachment file_0.pdf from mail Claim your $10M price now! from amazon@amazon-some-indian-site.org
DEBUG    paperless_mail:mail.py:665 Rule test2.testrule2: Processed 1 matching mail(s)
`
