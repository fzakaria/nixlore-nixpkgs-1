From: "leona-ya" <leona-ya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] paperless-ngx: 2.7.2 -> 2.8.5
Date: Mon, 13 May 2024 19:40:51 +0000
Message-ID: <311451.c2108663317@nixpkgs.nixlore.dev>
In-Reply-To: <311451@nixpkgs.nixlore.dev>
References: <311451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311451#issuecomment-2108663317
X-GitHub-Login: leona-ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently the package doesn't build because of this test failure
```
_________________ TestDocumentApi.test_document_history_action _________________
[gw5] linux -- Python 3.11.9 /nix/store/lpi16513bai8kg2bd841745vzk72475x-python3-3.11.9/bin/python3.11

self = <documents.tests.test_api_documents.TestDocumentApi testMethod=test_document_history_action>

    def test_document_history_action(self):
        """
        GIVEN:
            - Document
        WHEN:
            - Document is updated
        THEN:
            - Audit log contains changes
        """
        doc = Document.objects.create(
            title="First title",
            checksum="123",
            mime_type="application/pdf",
        )
        self.client.force_login(user=self.user)
        self.client.patch(
            f"/api/documents/{doc.pk}/",
            {"title": "New title"},
            format="json",
        )

        response = self.client.get(f"/api/documents/{doc.pk}/history/")
        self.assertEqual(response.status_code, status.HTTP_200_OK)
        self.assertEqual(len(response.data), 2)
        self.assertEqual(response.data[0]["actor"]["id"], self.user.id)
        self.assertEqual(response.data[0]["action"], "update")
>       self.assertEqual(
            response.data[0]["changes"],
            {"title": ["First title", "New title"]},
        )
E       AssertionError: '{"title": ["First title", "New title"]}' != {'title': ['First title', 'New title']}

src/documents/tests/test_api_documents.py:345: AssertionError
```
I really don't understand why this fails this way. This is a new test, but it seems to succeed in the upstream pipeline? I didn't discover any dependency differences, but I also didn't check all of them (only the ones that made sense to me). Anyone has an idea?
