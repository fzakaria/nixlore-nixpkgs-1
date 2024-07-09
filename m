From: "hauskens" <hauskens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Open WebUI: Web Search use Google PSE causes core dump
Date: Tue, 09 Jul 2024 18:11:20 +0000
Message-ID: <325673.c2218349723@nixpkgs.nixlore.dev>
In-Reply-To: <325673@nixpkgs.nixlore.dev>
References: <325673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/325673#issuecomment-2218349723
X-GitHub-Login: hauskens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I do not know if this is useful, but i am able to trigger a similar issue with Web Search using SearXNG.

`journalctl -u open-webui.service -r`
```
Jul 09 19:36:29 caretaker systemd[1]: open-webui.service: Consumed 8.047s CPU time, received 554.0K IP traffic, sent 93.8K IP traffic.
Jul 09 19:36:29 caretaker systemd[1]: open-webui.service: Failed with result 'core-dump'.
Jul 09 19:36:29 caretaker systemd[1]: open-webui.service: Main process exited, code=dumped, status=8/FPE
Jul 09 19:36:29 caretaker open-webui[68691]: [47B blob data]
Jul 09 19:36:26 caretaker open-webui[68691]: INFO:apps.rag.main:deleting existing collection 75320a4f111e32e16e0c19dd8440f5acc084d8b40884357664ad68c8c2ee0ad
Jul 09 19:36:26 caretaker open-webui[68691]: lc. Archived from the original on 4 March 2016. Retrieved 28 January 2016.\n\n^ a b c Watts, Steve (24 October 2013). "How Europe inspired Pokemon X and Y\'s creature designs". Shacknews. GameFly. Archived from the original on 19 July 201>
Jul 09 19:36:26 caretaker open-webui[68691]: INFO:apps.rag.main:store_docs_in_vector_db [Document(page_content='List of Pokémon - Wikipedia\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\nJump to content\n\n\n\n\n\n\n\nMain menu\n\n\n\n\n\nMain menu\nmove to s>
Jul 09 19:36:26 caretaker open-webui[68691]: lc. Archived from the original on 4 March 2016. Retrieved 28 January 2016.\n\n^ a b c Watts, Steve (24 October 2013). "How Europe inspired Pokemon X and Y\'s creature designs". Shacknews. GameFly. Archived from the original on 19 July 201>
Jul 09 19:36:26 caretaker open-webui[68691]: INFO:apps.rag.main:store_data_in_vector_db [Document(page_content='List of Pokémon - Wikipedia\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\nJump to content\n\n\n\n\n\n\n\nMain menu\n\n\n\n\n\nMain menu\nmove to s>
Jul 09 19:36:25 caretaker open-webui[68691]: DEBUG:urllib3.connectionpool:https://en.wikipedia.org:443 "GET /wiki/List_of_Pok%C3%A9mon HTTP/1.1" 200 384347
Jul 09 19:36:25 caretaker open-webui[68691]: DEBUG:urllib3.connectionpool:Starting new HTTPS connection (1): en.wikipedia.org:443
Jul 09 19:36:25 caretaker open-webui[68691]: DEBUG:urllib3.connectionpool:http://127.0.0.1:8123 "GET /search?q=how+many+pokemon+are+there%3F&format=json&pageno=1&safesearch=1&language=en-US&time_range=&categories=&theme=simple&image_proxy=0 HTTP/1.1" 200 28509
Jul 09 19:36:23 caretaker open-webui[68691]: DEBUG:urllib3.connectionpool:Starting new HTTP connection (1): 127.0.0.1:8123
Jul 09 19:36:23 caretaker open-webui[68691]: DEBUG:apps.rag.search.searxng:searching http://127.0.0.1:8123/search
```

`journalctl -u systemd-coredump@2-68764-0.service > log`
[systemd-coredump.log](https://github.com/user-attachments/files/16147386/systemd-coredump.log)

Documents > Hybrid search off
Documents > Embedding Model Engine > Default
Web Search > Search Result Count = 1


----

In my case it seems to be related to the `Documents > Embedding Model Engine`. 
Changing it to `Ollama` and selecing a model i managed to get it to work.
